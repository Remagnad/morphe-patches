.class public final Lpb/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/shared/system/TaskStackChangeListener;


# instance fields
.field public final synthetic a:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;)V
    .locals 0

    iput-object p1, p0, Lpb/l;->a:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTaskFocusChanged(IZ)V
    .locals 2

    iget-object p0, p0, Lpb/l;->a:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    if-nez p2, :cond_0

    const-string p1, "Block stack change"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 p1, 0x0

    const/4 p2, 0x3

    const-wide/16 v0, 0x0

    invoke-static {p0, v0, v1, p1, p2}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->e(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;I)V

    return-void
.end method

.method public final onTaskRemoved(I)V
    .locals 3

    const/4 p1, 0x0

    const/4 v0, 0x3

    iget-object p0, p0, Lpb/l;->a:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    const-wide/16 v1, 0x0

    invoke-static {p0, v1, v2, p1, v0}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->e(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;I)V

    return-void
.end method

.method public final onTaskStackChanged()V
    .locals 4

    sget-object v0, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSplitShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0xc8

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x2

    iget-object p0, p0, Lpb/l;->a:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    invoke-static {p0, v0, v1, v2, v3}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->e(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;I)V

    return-void
.end method
