.class public final Lgl/o;
.super Lgl/m0;
.source "SourceFile"


# instance fields
.field public A:Lgl/n;

.field public B:Lgl/n;

.field public C:Lgl/n;

.field public D:Lgl/n;

.field public E:Lgl/n;

.field public F:Lgl/n;

.field public G:Lgl/n;

.field public H:Lgl/n;

.field public I:Lgl/n;

.field public J:Lgl/n;

.field public final a:Landroid/content/Context;

.field public final b:Lcom/honeyspace/sdk/HoneyInfo;

.field public final c:Lcom/honeyspace/sdk/HoneyData;

.field public final d:Lcom/honeyspace/common/di/HoneyCoroutineModule;

.field public final e:Lgl/t;

.field public final f:Lgl/q;

.field public g:Lgl/n;

.field public h:Ljavax/inject/Provider;

.field public i:Ldagger/internal/Factory;

.field public j:Lgl/n;

.field public k:Ljavax/inject/Provider;

.field public l:Lgl/n;

.field public m:Lgl/n;

.field public n:Lgl/n;

.field public o:Lgl/n;

.field public p:Lgl/n;

.field public q:Ljavax/inject/Provider;

.field public r:Ljavax/inject/Provider;

.field public s:Lgl/n;

.field public t:Lgl/n;

.field public u:Lgl/n;

.field public v:Lgl/n;

.field public w:Lgl/n;

.field public x:Lgl/n;

.field public y:Lgl/n;

.field public z:Lgl/n;


# direct methods
.method public constructor <init>(Lgl/t;Lgl/q;Lcom/honeyspace/common/di/HoneyCoroutineModule;Landroid/content/Context;Landroidx/lifecycle/Lifecycle;Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;)V
    .locals 13

    move-object v6, p0

    invoke-direct {p0}, Lgl/m0;-><init>()V

    move-object v7, p1

    iput-object v7, v6, Lgl/o;->e:Lgl/t;

    move-object v8, p2

    iput-object v8, v6, Lgl/o;->f:Lgl/q;

    move-object/from16 v0, p4

    iput-object v0, v6, Lgl/o;->a:Landroid/content/Context;

    move-object/from16 v0, p6

    iput-object v0, v6, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    move-object/from16 v0, p7

    iput-object v0, v6, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    move-object/from16 v0, p3

    iput-object v0, v6, Lgl/o;->d:Lcom/honeyspace/common/di/HoneyCoroutineModule;

    new-instance v9, Lgl/n;

    const/4 v4, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v5, 0x0

    move-object v0, v9

    move-object v1, p1

    move-object v2, p2

    move-object v3, p0

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->g:Lgl/n;

    new-instance v9, Lgl/n;

    const/4 v4, 0x2

    move-object v0, v9

    move v5, v12

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    invoke-static {v9}, Ldagger/internal/DoubleCheck;->provider(Ljavax/inject/Provider;)Ljavax/inject/Provider;

    move-result-object v0

    iput-object v0, v6, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-static/range {p5 .. p5}, Ldagger/internal/InstanceFactory;->createNullable(Ljava/lang/Object;)Ldagger/internal/Factory;

    move-result-object v0

    iput-object v0, v6, Lgl/o;->i:Ldagger/internal/Factory;

    new-instance v9, Lgl/n;

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->j:Lgl/n;

    new-instance v9, Lgl/n;

    const/4 v4, 0x4

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    invoke-static {v9}, Ldagger/internal/DoubleCheck;->provider(Ljavax/inject/Provider;)Ljavax/inject/Provider;

    move-result-object v0

    iput-object v0, v6, Lgl/o;->k:Ljavax/inject/Provider;

    new-instance v9, Lgl/n;

    const/4 v4, 0x3

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->l:Lgl/n;

    new-instance v9, Lgl/n;

    const/4 v4, 0x5

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->m:Lgl/n;

    new-instance v9, Lgl/n;

    const/4 v4, 0x6

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->n:Lgl/n;

    new-instance v9, Lgl/n;

    const/4 v4, 0x7

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->o:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x8

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->p:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0xa

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    invoke-static {v9}, Ldagger/internal/DoubleCheck;->provider(Ljavax/inject/Provider;)Ljavax/inject/Provider;

    move-result-object v0

    iput-object v0, v6, Lgl/o;->q:Ljavax/inject/Provider;

    new-instance v9, Lgl/n;

    const/16 v4, 0xb

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    invoke-static {v9}, Ldagger/internal/DoubleCheck;->provider(Ljavax/inject/Provider;)Ljavax/inject/Provider;

    move-result-object v0

    iput-object v0, v6, Lgl/o;->r:Ljavax/inject/Provider;

    new-instance v9, Lgl/n;

    const/16 v4, 0x9

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->s:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0xc

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->t:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0xd

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->u:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0xe

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->v:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0xf

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->w:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x10

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->x:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x11

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->y:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x12

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->z:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x13

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->A:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x14

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->B:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x15

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->C:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x16

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->D:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x17

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->E:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x18

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->F:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x19

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->G:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x1a

    move-object v0, v9

    move v5, v12

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->H:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x1b

    move-object v0, v9

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->I:Lgl/n;

    new-instance v9, Lgl/n;

    const/16 v4, 0x1c

    move-object v0, v9

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v9, v6, Lgl/o;->J:Lgl/n;

    return-void
.end method

.method public static a(Lgl/o;Leb/h1;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object v2, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object v2, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v2, v0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object v2, p1, Leb/o0;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v2, v1, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v2, p1, Leb/o0;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v2, v1, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v2, p1, Leb/o0;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-virtual {p0}, Lgl/o;->w()Leb/w2;

    move-result-object v2

    iput-object v2, p1, Leb/o0;->openFolderStore:Leb/w2;

    invoke-virtual {p0}, Lgl/o;->v()Leb/o2;

    move-result-object p0

    iput-object p0, p1, Leb/o0;->openFolderFactory:Leb/o2;

    iget-object p0, v0, Lgl/q;->J1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iput-object p0, p1, Leb/o0;->whiteBgColorUpdater:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object p0, v1, Lgl/t;->r:Ljavax/inject/Provider;

    iput-object p0, p1, Leb/o0;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    iget-object p0, v1, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p0, p1, Leb/o0;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object p0, v0, Lgl/q;->p3:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iput-object p0, p1, Leb/o0;->lockOperator:Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iget-object p0, v1, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iput-object p0, p1, Leb/o0;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object p0, v0, Lgl/q;->o3:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object p0, p1, Leb/o0;->vibratorUtil:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object p0, v1, Lgl/t;->o2:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iput-object p0, p1, Leb/o0;->workProfileStringCache:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iget-object p0, v1, Lgl/t;->G1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iput-object p0, p1, Leb/o0;->appTimerDataSource:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object p0, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p0, p1, Leb/o0;->preferenceSettings:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object p0, v0, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemController;

    iput-object p0, p1, Leb/h1;->systemController:Lcom/honeyspace/sdk/HoneySystemController;

    return-void
.end method

.method public static b(Lgl/o;Lqk/n;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v0, Lgl/q;->x1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/SPayHandler;

    iput-object p0, p1, Lqk/n;->sPayHandler:Lcom/honeyspace/ui/common/SPayHandler;

    return-void
.end method

.method public static c(Lgl/o;Lnb/l;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v0, Lgl/q;->O1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    iput-object p0, p1, Lnb/l;->taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    return-void
.end method

.method public static d(Lgl/o;Lxb/m0;)V
    .locals 13

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object v2, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object v2, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v2, v0, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v2, p1, Lxb/m0;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v2, v0, Lgl/q;->x1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/SPayHandler;

    iput-object v2, p1, Lxb/m0;->payHandler:Lcom/honeyspace/ui/common/SPayHandler;

    iget-object v2, v0, Lgl/q;->A1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyWindowController;

    iput-object v2, p1, Lxb/m0;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    iget-object v2, v0, Lgl/q;->g1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iput-object v2, p1, Lxb/m0;->clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iget-object v2, v0, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object v2, p1, Lxb/m0;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v2, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v2, p1, Lxb/m0;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v2, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    iput-object v3, p1, Lxb/m0;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    iput-object v2, p1, Lxb/m0;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v2, v1, Lgl/t;->N0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    iput-object v2, p1, Lxb/m0;->minusOnePageUtils:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    iget-object v2, v0, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneySystemController;

    iput-object v2, p1, Lxb/m0;->honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

    iget-object v2, v1, Lgl/t;->B0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iput-object v2, p1, Lxb/m0;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    new-instance v2, Lac/i;

    iget-object v4, p0, Lgl/o;->a:Landroid/content/Context;

    iget-object p0, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v5, p0

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v6, p0

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object p0, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v7, p0

    check-cast v7, Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object p0, v1, Lgl/t;->B0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v8, p0

    check-cast v8, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iget-object v9, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object p0, v0, Lgl/q;->J1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v10, p0

    check-cast v10, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object p0, v0, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v11, p0

    check-cast v11, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v12, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-object v3, v2

    invoke-direct/range {v3 .. v12}, Lac/i;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V

    iput-object v2, p1, Lxb/m0;->homescreenMultiselectPanel:Lac/i;

    return-void
.end method

.method public static e(Lgl/o;Lhc/q1;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v0, Lgl/q;->q3:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/LocatedAppBouncing;

    iput-object p0, p1, Lhc/q1;->locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    iget-object p0, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p0, p1, Lhc/q1;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object p0, v0, Lgl/q;->O1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    iput-object p0, p1, Lhc/q1;->taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    iget-object p0, v0, Lgl/q;->g1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iput-object p0, p1, Lhc/q1;->clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    return-void
.end method

.method public static f(Lgl/o;Lhc/x1;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v0, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v0, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    return-void
.end method

.method public static g(Lgl/o;Loc/s;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v0, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v0, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p0, p1, Loc/s;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-void
.end method

.method public static h(Lgl/o;Lhc/m2;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p0, p1, Lhc/m2;->screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-void
.end method

.method public static i(Lgl/o;Lvc/i;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v0, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p0, p1, Lvc/i;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object p0, v0, Lgl/q;->x1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/SPayHandler;

    iput-object p0, p1, Lvc/i;->payHandler:Lcom/honeyspace/ui/common/SPayHandler;

    return-void
.end method

.method public static j(Lgl/o;Lhc/k3;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v0, Lgl/q;->g1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iput-object p0, p1, Lhc/k3;->clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iget-object p0, v0, Lgl/q;->O1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    iput-object p0, p1, Lhc/k3;->taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    return-void
.end method

.method public static k(Lgl/o;Lr9/n;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v0, Lgl/q;->A1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyWindowController;

    iput-object p0, p1, Lr9/n;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    iget-object p0, v1, Lgl/t;->p2:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le9/d;

    iput-object p0, p1, Lr9/n;->searchHoneyPotManager:Le9/d;

    iget-object p0, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p0, p1, Lr9/n;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-void
.end method

.method public static l(Lgl/o;Lfd/v0;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v0, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v0, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    return-void
.end method

.method public static m(Lgl/o;Lqd/h;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v0, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v0, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p0, p1, Lqd/h;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-void
.end method

.method public static n(Lgl/o;Lie/q1;)V
    .locals 5

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object v2, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object v2, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    new-instance v2, Lie/n;

    iget-object v3, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    iget-object p0, p0, Lgl/o;->a:Landroid/content/Context;

    invoke-direct {v2, p0, v4}, Lie/n;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iput-object v2, p1, Lie/q1;->gestureEventController:Lie/n;

    new-instance v2, Lie/u;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    iget-object v4, v1, Lgl/t;->R0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lsf/b;

    iget-object v0, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-direct {v2, v3, v4, p0, v0}, Lie/u;-><init>(Lkotlinx/coroutines/CoroutineDispatcher;Lsf/b;Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iput-object v2, p1, Lie/q1;->gestureRecentViewController:Lie/u;

    new-instance p0, Lie/b0;

    invoke-direct {p0}, Lie/b0;-><init>()V

    iput-object p0, p1, Lie/q1;->overviewCommandController:Lie/b0;

    invoke-virtual {v1}, Lgl/t;->n0()Lre/g;

    move-result-object p0

    iput-object p0, p1, Lie/q1;->vibrator:Lre/g;

    return-void
.end method

.method public static o(Lgl/o;Laf/j;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v0, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v0, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    return-void
.end method

.method public static p(Lgl/o;Lxd/r0;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v1, Lgl/t;->t2:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lxd/k;

    iput-object p0, p1, Lxd/r0;->taskbarEventHandler:Lxd/k;

    iget-object p0, v0, Lgl/q;->O1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    iput-object p0, p1, Lxd/r0;->taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    iget-object p0, v0, Lgl/q;->F1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    iput-object p0, p1, Lxd/r0;->taskbarStashTips:Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    iget-object p0, v0, Lgl/q;->P1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    iput-object p0, p1, Lxd/r0;->taskbarRecentTips:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    iget-object p0, v0, Lgl/q;->j1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/model/FolderStyle;

    iput-object p0, p1, Lxd/r0;->folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;

    iget-object p0, v0, Lgl/q;->q3:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/LocatedAppBouncing;

    iput-object p0, p1, Lxd/r0;->locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    iget-object p0, v0, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object p0, p1, Lxd/r0;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    return-void
.end method

.method public static q(Lgl/o;Lgf/a0;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v0, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemController;

    iput-object p0, p1, Lgf/a0;->honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

    return-void
.end method

.method public static r(Lgl/o;Lof/b5;)V
    .locals 3

    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v1, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v1, p0, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v1, p0, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v1, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v1, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v2, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v2, p0, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v1, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object p0, p0, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object p0, v1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object p0, v1, Lgl/t;->u2:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/performance/DeJankUtils;

    iput-object p0, p1, Lof/b5;->deJankUtils:Lcom/honeyspace/common/performance/DeJankUtils;

    iget-object p0, v0, Lgl/q;->w3:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iput-object p0, p1, Lof/b5;->pageReorder:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iget-object p0, v0, Lgl/q;->A1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyWindowController;

    iput-object p0, p1, Lof/b5;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    iget-object p0, v0, Lgl/q;->q3:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/LocatedAppBouncing;

    iput-object p0, p1, Lof/b5;->locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    iget-object p0, v0, Lgl/q;->L1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    iput-object p0, p1, Lof/b5;->containerDataRetriever:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    return-void
.end method

.method public static s(Lgl/o;)Lxd/m;
    .locals 2

    new-instance v0, Lxd/m;

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v1, v1, Lgl/t;->I1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    iget-object p0, p0, Lgl/o;->a:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lxd/m;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    return-object v0
.end method

.method public static t(Lgl/o;)Lxd/x0;
    .locals 2

    new-instance v0, Lxd/x0;

    iget-object v1, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, v1, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object p0, p0, Lgl/o;->a:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lxd/x0;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    return-object v0
.end method


# virtual methods
.method public final getHoneys()Ljava/util/Map;
    .locals 3

    const-string v0, "expectedSize"

    const/16 v1, 0x19

    invoke-static {v1, v0}, Lk9/c;->i(ILjava/lang/String;)V

    new-instance v0, Lj6/d;

    invoke-direct {v0, v1}, Lj6/d;-><init>(I)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->g:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->APP_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->j:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->l:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->EDGE_FOLDER:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->m:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->APPSEDGE:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->n:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->APPS_PICKER:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->o:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->VERTICAL_APPLIST:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->p:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->s:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->t:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->FROMRECENT:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->u:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->HISTORY:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->v:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->HOME_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->w:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->x:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->MORETASKS:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->y:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->z:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->PREVIEW_WINDOW:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->A:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->RECENT_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->B:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->C:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->STACKEDWIDGET:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->D:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->SUGGESTED_APPS:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->E:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->TASKLIST:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->F:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->TASKSWITCHER:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->G:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->TASKBAR:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->H:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lgl/o;->I:Lgl/n;

    invoke-virtual {v0, v1, v2}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    iget-object p0, p0, Lgl/o;->J:Lgl/n;

    invoke-virtual {v0, v1, p0}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lj6/d;->a()Lq7/i0;

    move-result-object p0

    return-object p0
.end method

.method public final inject(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;)V
    .locals 1

    .line 6
    iget-object v0, p0, Lgl/o;->f:Lgl/q;

    iget-object v0, v0, Lgl/q;->h1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/quickoption/DeepShortcut;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->injectDeepShortcut(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/quickoption/DeepShortcut;)V

    .line 7
    iget-object p0, p0, Lgl/o;->e:Lgl/t;

    iget-object v0, p0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->injectCommonDataSource(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)V

    .line 8
    iget-object v0, p0, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->injectShortcutDataSource(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V

    .line 9
    iget-object p0, p0, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->injectSaLogging(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/common/log/SALogging;)V

    return-void
.end method

.method public final inject(Lcom/honeyspace/ui/common/quickoption/NotificationView;)V
    .locals 1

    .line 3
    iget-object p0, p0, Lgl/o;->e:Lgl/t;

    iget-object v0, p0, Lgl/t;->E1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/NotificationView_MembersInjector;->injectNotificationManager(Lcom/honeyspace/ui/common/quickoption/NotificationView;Lcom/honeyspace/ui/common/quickoption/NotificationManager;)V

    .line 4
    iget-object v0, p0, Lgl/t;->v2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/NotificationView_MembersInjector;->injectQuickOptionColorUtils(Lcom/honeyspace/ui/common/quickoption/NotificationView;Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;)V

    .line 5
    iget-object p0, p0, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/quickoption/NotificationView_MembersInjector;->injectSaLogging(Lcom/honeyspace/ui/common/quickoption/NotificationView;Lcom/honeyspace/common/log/SALogging;)V

    return-void
.end method

.method public final inject(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lgl/o;->e:Lgl/t;

    iget-object v0, p0, Lgl/t;->v2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;->injectQuickOptionColorUtils(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;)V

    .line 2
    iget-object p0, p0, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;->injectSaLogging(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/common/log/SALogging;)V

    return-void
.end method

.method public final u()Ly9/a;
    .locals 4

    new-instance v0, Ly9/a;

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v1, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lgl/o;->f:Lgl/q;

    iget-object v2, p0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v3, p0, Lgl/q;->k2:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ly9/b;

    iget-object p0, p0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-direct {v0, v1, v2, v3, p0}, Ly9/a;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Ly9/b;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    return-object v0
.end method

.method public final v()Leb/o2;
    .locals 2

    new-instance v0, Leb/o2;

    invoke-direct {v0}, Leb/o2;-><init>()V

    iget-object v1, p0, Lgl/o;->e:Lgl/t;

    iget-object v1, v1, Lgl/t;->q:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/DisplayHelper;

    iput-object v1, v0, Leb/o2;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    iget-object p0, p0, Lgl/o;->f:Lgl/q;

    iget-object v1, p0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v1, v0, Leb/o2;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object p0, p0, Lgl/q;->A1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyWindowController;

    iput-object p0, v0, Leb/o2;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    return-object v0
.end method

.method public final w()Leb/w2;
    .locals 3

    new-instance v0, Leb/w2;

    invoke-direct {v0}, Leb/w2;-><init>()V

    iget-object v1, p0, Lgl/o;->f:Lgl/q;

    iget-object v2, v1, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object v2, v0, Leb/w2;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object p0, p0, Lgl/o;->e:Lgl/t;

    iget-object p0, p0, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iput-object p0, v0, Leb/w2;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object p0, v1, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object p0, v0, Leb/w2;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    return-object v0
.end method
