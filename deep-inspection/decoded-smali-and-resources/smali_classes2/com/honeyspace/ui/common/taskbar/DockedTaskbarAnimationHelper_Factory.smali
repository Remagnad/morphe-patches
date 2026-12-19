.class public final Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;",
        ">;"
    }
.end annotation


# instance fields
.field private final combinedDexInfoProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/dex/CombinedDexInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/dex/CombinedDexInfo;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper_Factory;->combinedDexInfoProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/dex/CombinedDexInfo;",
            ">;)",
            "Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper_Factory;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper_Factory;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;-><init>(Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper_Factory;->combinedDexInfoProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-static {p0}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper_Factory;->newInstance(Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper_Factory;->get()Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    move-result-object p0

    return-object p0
.end method
