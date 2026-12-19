.class public final Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;",
        ">;"
    }
.end annotation


# instance fields
.field private final clipDataHelperProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/drag/ClipDataHelper;",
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
            "Lcom/honeyspace/ui/common/drag/ClipDataHelper;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl_MembersInjector;->clipDataHelperProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/drag/ClipDataHelper;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl_MembersInjector;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectClipDataHelper(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;Lcom/honeyspace/ui/common/drag/ClipDataHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl_MembersInjector;->clipDataHelperProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl_MembersInjector;->injectClipDataHelper(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;Lcom/honeyspace/ui/common/drag/ClipDataHelper;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;)V

    return-void
.end method
