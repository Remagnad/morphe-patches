.class public final Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"


# instance fields
.field public final e:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;->e:Ljava/util/LinkedHashMap;

    return-void
.end method
