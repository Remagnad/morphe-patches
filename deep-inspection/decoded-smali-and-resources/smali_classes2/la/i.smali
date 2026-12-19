.class public final Lla/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lla/a;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lla/i;->e:Landroid/content/Context;

    iput-object p2, p0, Lla/i;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lha/e;)Z
    .locals 2

    const-string v0, "icon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    instance-of v0, p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_0

    check-cast p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_2

    sget-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    iget-object v1, p0, Lla/i;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-boolean v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->s1:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x3

    goto :goto_1

    :cond_1
    const/4 v1, 0x1

    :goto_1
    iget-object p0, p0, Lla/i;->e:Landroid/content/Context;

    invoke-virtual {v0, p0, p1, p2, v1}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->executeAppItem(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    :cond_2
    const/4 p0, 0x0

    return p0
.end method
