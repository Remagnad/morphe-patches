.class public final Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"


# instance fields
.field public deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:[Ljava/lang/Integer;

.field public h:Z

.field public i:Z

.field public j:Ljava/lang/String;

.field public k:Lcom/honeyspace/sdk/HoneyState;

.field public l:I

.field public m:I

.field public n:I

.field public final o:Ljava/util/ArrayList;

.field public final p:Ljava/util/ArrayList;

.field public final q:Ljava/util/ArrayList;

.field public r:Z

.field public s:I


# direct methods
.method public constructor <init>()V
    .locals 4
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const/4 v3, 0x1

    aput-object v2, v0, v3

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->e:[Ljava/lang/Integer;

    const-string v0, "Personal"

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->j:Ljava/lang/String;

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    iput v1, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->l:I

    const/4 v0, 0x4

    iput v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->m:I

    const/4 v0, 0x5

    iput v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->n:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->o:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->p:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->q:Ljava/util/ArrayList;

    iput-boolean v3, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->r:Z

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->o:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->i:Z

    const-string v0, "Personal"

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->j:Ljava/lang/String;

    return-void
.end method
