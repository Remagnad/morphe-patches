.class public final Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService$serviceConnection$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    sget-object p0, Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;->INSTANCE:Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;

    new-instance p0, Landroid/os/Messenger;

    invoke-direct {p0, p2}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;->access$setMessenger$p(Landroid/os/Messenger;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const/4 p0, 0x0

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;->access$setMessenger$p(Landroid/os/Messenger;)V

    return-void
.end method
