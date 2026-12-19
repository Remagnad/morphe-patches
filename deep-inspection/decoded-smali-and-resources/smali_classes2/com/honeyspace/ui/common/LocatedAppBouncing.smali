.class public final Lcom/honeyspace/ui/common/LocatedAppBouncing;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private bouncingHoney:Lcom/honeyspace/sdk/ItemSearchable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final resetLocatedApp()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/LocatedAppBouncing;->bouncingHoney:Lcom/honeyspace/sdk/ItemSearchable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/ItemSearchable;->resetLocatedApp()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/LocatedAppBouncing;->bouncingHoney:Lcom/honeyspace/sdk/ItemSearchable;

    :cond_0
    return-void
.end method

.method public final setLocatedApp(Lcom/honeyspace/sdk/ItemSearchable;)V
    .locals 1

    const-string v0, "icon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/LocatedAppBouncing;->bouncingHoney:Lcom/honeyspace/sdk/ItemSearchable;

    return-void
.end method
