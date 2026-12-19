.class public final synthetic Lcom/android/systemui/shared/system/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/android/wm/shell/util/CounterRotator;

.field public final synthetic h:Lcom/android/wm/shell/util/CounterRotator;

.field public final synthetic i:Landroid/window/TransitionInfo;

.field public final synthetic j:Landroid/util/ArrayMap;

.field public final synthetic k:Landroid/window/IRemoteTransitionFinishedCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/wm/shell/util/CounterRotator;Lcom/android/wm/shell/util/CounterRotator;Landroid/window/TransitionInfo;Landroid/util/ArrayMap;Landroid/window/IRemoteTransitionFinishedCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/shared/system/a;->e:Lcom/android/wm/shell/util/CounterRotator;

    iput-object p2, p0, Lcom/android/systemui/shared/system/a;->h:Lcom/android/wm/shell/util/CounterRotator;

    iput-object p3, p0, Lcom/android/systemui/shared/system/a;->i:Landroid/window/TransitionInfo;

    iput-object p4, p0, Lcom/android/systemui/shared/system/a;->j:Landroid/util/ArrayMap;

    iput-object p5, p0, Lcom/android/systemui/shared/system/a;->k:Landroid/window/IRemoteTransitionFinishedCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/shared/system/a;->j:Landroid/util/ArrayMap;

    iget-object v1, p0, Lcom/android/systemui/shared/system/a;->k:Landroid/window/IRemoteTransitionFinishedCallback;

    iget-object v2, p0, Lcom/android/systemui/shared/system/a;->e:Lcom/android/wm/shell/util/CounterRotator;

    iget-object v3, p0, Lcom/android/systemui/shared/system/a;->h:Lcom/android/wm/shell/util/CounterRotator;

    iget-object p0, p0, Lcom/android/systemui/shared/system/a;->i:Landroid/window/TransitionInfo;

    invoke-static {v2, v3, p0, v0, v1}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat$1;->a(Lcom/android/wm/shell/util/CounterRotator;Lcom/android/wm/shell/util/CounterRotator;Landroid/window/TransitionInfo;Landroid/util/ArrayMap;Landroid/window/IRemoteTransitionFinishedCallback;)V

    return-void
.end method
