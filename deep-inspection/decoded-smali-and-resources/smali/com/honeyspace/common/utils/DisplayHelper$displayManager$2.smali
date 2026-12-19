.class final Lcom/honeyspace/common/utils/DisplayHelper$displayManager$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/DisplayHelper;-><init>(Landroid/content/Context;)V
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
.field final synthetic this$0:Lcom/honeyspace/common/utils/DisplayHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/DisplayHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/DisplayHelper$displayManager$2;->this$0:Lcom/honeyspace/common/utils/DisplayHelper;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/hardware/display/DisplayManager;
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$displayManager$2;->this$0:Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 2
    sget-object v0, Ln0/g;->a:Ljava/lang/Object;

    .line 3
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-static {p0, v0}, Lo0/c;->b(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 4
    check-cast p0, Landroid/hardware/display/DisplayManager;

    return-object p0

    .line 5
    :cond_0
    invoke-static {v0}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p0

    .line 6
    invoke-virtual {p0}, Lkotlin/jvm/internal/e;->b()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Cannot find system service "

    const-string v1, "."

    .line 7
    invoke-static {v0, p0, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 8
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 14
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper$displayManager$2;->invoke()Landroid/hardware/display/DisplayManager;

    move-result-object p0

    return-object p0
.end method
