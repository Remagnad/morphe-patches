.class public final Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:I


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    const-string v0, "WorkspaceSpaceSharedViewModel"

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;->e:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;->h:I

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;->e:Ljava/lang/String;

    return-object p0
.end method
