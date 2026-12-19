.class final Lcom/honeyspace/transition/delegate/TopTasksDrawManager$anim$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/TopTasksDrawManager;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/delegate/TopTasksDrawManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$anim$1$1;->this$0:Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$anim$1$1;->invoke(Landroid/graphics/RectF;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$anim$1$1;->this$0:Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getCurrentUpdater$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lum/c;

    move-result-object p0

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
