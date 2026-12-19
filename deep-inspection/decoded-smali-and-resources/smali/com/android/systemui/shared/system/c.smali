.class public final synthetic Lcom/android/systemui/shared/system/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/shared/system/c;->e:I

    iput-object p2, p0, Lcom/android/systemui/shared/system/c;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a()V
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/system/c;->h:Ljava/lang/Object;

    check-cast p0, Landroid/view/IRemoteAnimationFinishedCallback;

    invoke-static {p0}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->a(Landroid/view/IRemoteAnimationFinishedCallback;)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/android/systemui/shared/system/c;->e:I

    iget-object v1, p0, Lcom/android/systemui/shared/system/c;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    invoke-direct {p0}, Lcom/android/systemui/shared/system/c;->a()V

    return-void

    :pswitch_0
    check-cast v1, Lcom/android/systemui/shared/system/RemoteTransitionCompat$RecentsControllerWrap;

    invoke-static {v1}, Lcom/android/systemui/shared/system/RemoteTransitionCompat$RecentsControllerWrap;->a(Lcom/android/systemui/shared/system/RemoteTransitionCompat$RecentsControllerWrap;)V

    return-void

    :pswitch_1
    check-cast v1, Lcom/android/systemui/shared/system/RemoteTransitionCompat$RecentsControllerWrap;

    invoke-static {v1}, Lcom/android/systemui/shared/system/RemoteTransitionCompat$RecentsControllerWrap;->b(Lcom/android/systemui/shared/system/RemoteTransitionCompat$RecentsControllerWrap;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
