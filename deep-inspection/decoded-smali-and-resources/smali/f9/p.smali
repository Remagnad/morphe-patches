.class public final Lf9/p;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lf9/s;

.field public final synthetic h:Landroid/hardware/devicestate/DeviceStateManager$FoldStateListener;


# direct methods
.method public constructor <init>(Lf9/s;Landroid/hardware/devicestate/DeviceStateManager$FoldStateListener;)V
    .locals 0

    iput-object p1, p0, Lf9/p;->e:Lf9/s;

    iput-object p2, p0, Lf9/p;->h:Landroid/hardware/devicestate/DeviceStateManager$FoldStateListener;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lf9/p;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 1

    .line 2
    iget-object v0, p0, Lf9/p;->e:Lf9/s;

    invoke-static {v0}, Lf9/s;->a(Lf9/s;)Landroid/hardware/devicestate/DeviceStateManager;

    move-result-object v0

    iget-object p0, p0, Lf9/p;->h:Landroid/hardware/devicestate/DeviceStateManager$FoldStateListener;

    check-cast p0, Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;

    invoke-virtual {v0, p0}, Landroid/hardware/devicestate/DeviceStateManager;->unregisterCallback(Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;)V

    return-void
.end method
