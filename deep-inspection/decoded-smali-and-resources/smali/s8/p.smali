.class public final Ls8/p;
.super Lcom/android/wm/shell/splitscreen/c;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lkotlinx/coroutines/CoroutineScope;

.field public h:Lcom/android/wm/shell/splitscreen/d;

.field public final synthetic i:Lcom/android/wm/shell/splitscreen/d;

.field public final j:Ljava/lang/String;

.field public final k:Ls8/o;

.field public final l:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/android/wm/shell/splitscreen/a;

    invoke-direct {v0}, Lcom/android/wm/shell/splitscreen/a;-><init>()V

    invoke-direct {p0}, Lcom/android/wm/shell/splitscreen/c;-><init>()V

    iput-object p1, p0, Ls8/p;->e:Lkotlinx/coroutines/CoroutineScope;

    iput-object v0, p0, Ls8/p;->h:Lcom/android/wm/shell/splitscreen/d;

    iput-object v0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    const-string p1, "SplitScreen"

    iput-object p1, p0, Ls8/p;->j:Ljava/lang/String;

    new-instance p1, Ls8/o;

    invoke-direct {p1, p0}, Ls8/o;-><init>(Ls8/p;)V

    iput-object p1, p0, Ls8/p;->k:Ls8/o;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ls8/p;->l:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final G(Landroid/app/PendingIntent;ILandroid/content/Intent;ILandroid/os/Bundle;Lcom/android/internal/logging/InstanceId;)V
    .locals 7

    iget-object v0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-interface/range {v0 .. v6}, Lcom/android/wm/shell/splitscreen/d;->G(Landroid/app/PendingIntent;ILandroid/content/Intent;ILandroid/os/Bundle;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final K(Landroid/app/PendingIntent;ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V
    .locals 10

    move-object v0, p0

    iget-object v0, v0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-interface/range {v0 .. v9}, Lcom/android/wm/shell/splitscreen/d;->K(Landroid/app/PendingIntent;ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final L(Z)V
    .locals 0

    iget-object p0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    invoke-interface {p0, p1}, Lcom/android/wm/shell/splitscreen/d;->L(Z)V

    return-void
.end method

.method public final O(Landroid/app/PendingIntent;ILandroid/content/pm/ShortcutInfo;Landroid/os/Bundle;Landroid/app/PendingIntent;ILandroid/content/pm/ShortcutInfo;Landroid/os/Bundle;IFLandroid/view/RemoteAnimationAdapter;Lcom/android/internal/logging/InstanceId;)V
    .locals 13

    move-object v0, p0

    iget-object v0, v0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    move-object v1, p1

    move v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    invoke-interface/range {v0 .. v12}, Lcom/android/wm/shell/splitscreen/d;->O(Landroid/app/PendingIntent;ILandroid/content/pm/ShortcutInfo;Landroid/os/Bundle;Landroid/app/PendingIntent;ILandroid/content/pm/ShortcutInfo;Landroid/os/Bundle;IFLandroid/view/RemoteAnimationAdapter;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final T(I)V
    .locals 0

    iget-object p0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    invoke-interface {p0, p1}, Lcom/android/wm/shell/splitscreen/d;->T(I)V

    return-void
.end method

.method public final U(Landroid/content/pm/ShortcutInfo;Landroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/view/RemoteAnimationAdapter;Lcom/android/internal/logging/InstanceId;)V
    .locals 9

    move-object v0, p0

    iget-object v0, v0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-interface/range {v0 .. v8}, Lcom/android/wm/shell/splitscreen/d;->U(Landroid/content/pm/ShortcutInfo;Landroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/view/RemoteAnimationAdapter;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final W(Landroid/app/PendingIntent;ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/view/RemoteAnimationAdapter;Lcom/android/internal/logging/InstanceId;)V
    .locals 10

    move-object v0, p0

    iget-object v0, v0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-interface/range {v0 .. v9}, Lcom/android/wm/shell/splitscreen/d;->W(Landroid/app/PendingIntent;ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/view/RemoteAnimationAdapter;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final X(I)V
    .locals 0

    iget-object p0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    invoke-interface {p0, p1}, Lcom/android/wm/shell/splitscreen/d;->X(I)V

    return-void
.end method

.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ls8/p;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final h([Landroid/view/RemoteAnimationTarget;)[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    invoke-interface {p0, p1}, Lcom/android/wm/shell/splitscreen/d;->h([Landroid/view/RemoteAnimationTarget;)[Landroid/view/RemoteAnimationTarget;

    move-result-object p0

    return-object p0
.end method

.method public final j(I)V
    .locals 0

    iget-object p0, p0, Ls8/p;->h:Lcom/android/wm/shell/splitscreen/d;

    invoke-interface {p0, p1}, Lcom/android/wm/shell/splitscreen/d;->j(I)V

    return-void
.end method

.method public final k(ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V
    .locals 9

    move-object v0, p0

    iget-object v0, v0, Ls8/p;->h:Lcom/android/wm/shell/splitscreen/d;

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-interface/range {v0 .. v8}, Lcom/android/wm/shell/splitscreen/d;->k(ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final l(ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/view/RemoteAnimationAdapter;Lcom/android/internal/logging/InstanceId;)V
    .locals 9

    move-object v0, p0

    iget-object v0, v0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-interface/range {v0 .. v8}, Lcom/android/wm/shell/splitscreen/d;->l(ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/view/RemoteAnimationAdapter;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final n(Landroid/app/PendingIntent;ILandroid/content/pm/ShortcutInfo;Landroid/os/Bundle;Landroid/app/PendingIntent;ILandroid/content/pm/ShortcutInfo;Landroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V
    .locals 13

    move-object v0, p0

    iget-object v0, v0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    move-object v1, p1

    move v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    invoke-interface/range {v0 .. v12}, Lcom/android/wm/shell/splitscreen/d;->n(Landroid/app/PendingIntent;ILandroid/content/pm/ShortcutInfo;Landroid/os/Bundle;Landroid/app/PendingIntent;ILandroid/content/pm/ShortcutInfo;Landroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final o([Landroid/view/RemoteAnimationTarget;)[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    invoke-interface {p0, p1}, Lcom/android/wm/shell/splitscreen/d;->o([Landroid/view/RemoteAnimationTarget;)[Landroid/view/RemoteAnimationTarget;

    move-result-object p0

    return-object p0
.end method

.method public final p(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;Landroid/os/UserHandle;Lcom/android/internal/logging/InstanceId;)V
    .locals 7

    iget-object v0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-interface/range {v0 .. v6}, Lcom/android/wm/shell/splitscreen/d;->p(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;Landroid/os/UserHandle;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final q(ILandroid/os/Bundle;ILandroid/os/Bundle;ILandroid/os/Bundle;IFIFZLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V
    .locals 14

    move-object v0, p0

    iget-object v0, v0, Ls8/p;->h:Lcom/android/wm/shell/splitscreen/d;

    move v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    invoke-interface/range {v0 .. v13}, Lcom/android/wm/shell/splitscreen/d;->q(ILandroid/os/Bundle;ILandroid/os/Bundle;ILandroid/os/Bundle;IFIFZLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final r(Landroid/content/pm/ShortcutInfo;Landroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V
    .locals 9

    move-object v0, p0

    iget-object v0, v0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-interface/range {v0 .. v8}, Lcom/android/wm/shell/splitscreen/d;->r(Landroid/content/pm/ShortcutInfo;Landroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final s(Lcom/android/wm/shell/splitscreen/g;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ls8/p;->l:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final t(IILandroid/os/Bundle;)V
    .locals 0

    iget-object p0, p0, Ls8/p;->i:Lcom/android/wm/shell/splitscreen/d;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/wm/shell/splitscreen/d;->t(IILandroid/os/Bundle;)V

    return-void
.end method

.method public final z(Lcom/android/wm/shell/splitscreen/g;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ls8/p;->l:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
