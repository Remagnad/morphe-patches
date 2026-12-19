.class final Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->startDrag(Landroid/view/View;Landroid/content/pm/ShortcutInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/e;"
    }
.end annotation


# instance fields
.field final synthetic $shortcutInfo:Landroid/content/pm/ShortcutInfo;

.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;Landroid/content/pm/ShortcutInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;->$shortcutInfo:Landroid/content/pm/ShortcutInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/drag/DropTarget;

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;->invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 10

    const-string v0, "dropTarget"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "<anonymous parameter 1>"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    instance-of p2, p1, Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;

    if-nez p2, :cond_0

    instance-of p2, p1, Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;

    if-nez p2, :cond_0

    .line 3
    instance-of p2, p1, Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;

    if-eqz p2, :cond_3

    .line 4
    :cond_0
    iget-object p2, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;

    invoke-static {p2}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->access$getSaLogging$p(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;)Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    .line 5
    iget-object p2, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 6
    sget-object p2, Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "301"

    goto :goto_0

    :cond_1
    const-string p1, "101"

    :goto_0
    move-object v2, p1

    const-string v3, "1039"

    const-wide/16 v4, 0x0

    .line 7
    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;->$shortcutInfo:Landroid/content/pm/ShortcutInfo;

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->isDeclaredInManifest()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 8
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;->$shortcutInfo:Landroid/content/pm/ShortcutInfo;

    invoke-virtual {p0}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    const-string p0, "App Option"

    :goto_1
    move-object v6, p0

    const-string p0, "if (shortcutInfo.isDecla\u2026                        }"

    .line 9
    invoke-static {v6, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x0

    const/16 v8, 0x28

    const/4 v9, 0x0

    .line 10
    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_3
    return-void
.end method
