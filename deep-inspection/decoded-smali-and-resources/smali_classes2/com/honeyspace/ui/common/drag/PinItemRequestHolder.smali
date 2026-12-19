.class public final Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private request:Landroid/content/pm/LauncherApps$PinItemRequest;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "PinItemRequestHolder"

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->tag:Ljava/lang/String;

    return-void
.end method

.method public static synthetic acceptRequest$default(Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;Landroid/os/Bundle;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->acceptRequest(Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public final acceptRequest(Landroid/os/Bundle;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->request:Landroid/content/pm/LauncherApps$PinItemRequest;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "accept pinItemRequest : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->request:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Landroid/content/pm/LauncherApps$PinItemRequest;->accept(Landroid/os/Bundle;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-nez p1, :cond_2

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->request:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/content/pm/LauncherApps$PinItemRequest;->accept()Z

    :cond_2
    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->request:Landroid/content/pm/LauncherApps$PinItemRequest;

    return-void
.end method

.method public final clearRequest()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->request:Landroid/content/pm/LauncherApps$PinItemRequest;

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setRequest(Landroid/content/pm/LauncherApps$PinItemRequest;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->request:Landroid/content/pm/LauncherApps$PinItemRequest;

    return-void
.end method
