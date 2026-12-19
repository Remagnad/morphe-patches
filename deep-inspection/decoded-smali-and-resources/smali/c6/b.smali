.class public abstract Lc6/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static v:I = -0x1


# instance fields
.field public final e:Landroid/app/Activity;

.field public final h:Lc6/c;

.field public final i:Landroid/os/Handler;

.field public final j:Lq0/c;

.field public final k:Lq0/c;

.field public final l:Lc6/g;

.field public final m:Lc6/d;

.field public final n:Lf/h0;

.field public o:Lb6/c;

.field public p:I

.field public q:Z

.field public r:I

.field public s:Lc6/a;

.field public t:Landroid/view/WindowManager$LayoutParams;

.field public u:Lc6/f;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lvb/b;Lc6/a;Landroid/os/Looper;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lq0/c;

    const-string v1, "Client"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lq0/c;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lc6/b;->j:Lq0/c;

    new-instance v1, Lq0/c;

    const-string v2, "Service"

    const/16 v3, 0xa

    invoke-direct {v1, v2, v3}, Lq0/c;-><init>(Ljava/lang/String;I)V

    iput-object v1, p0, Lc6/b;->k:Lq0/c;

    new-instance v1, Lf/h0;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p0}, Lf/h0;-><init>(ILjava/lang/Object;)V

    iput-object v1, p0, Lc6/b;->n:Lf/h0;

    const/4 v2, 0x0

    iput v2, p0, Lc6/b;->p:I

    iput-boolean v2, p0, Lc6/b;->q:Z

    iput v2, p0, Lc6/b;->r:I

    iput-object p1, p0, Lc6/b;->e:Landroid/app/Activity;

    iput-object p2, p0, Lc6/b;->h:Lc6/c;

    iput-object p3, p0, Lc6/b;->s:Lc6/a;

    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lc6/b;->i:Landroid/os/Handler;

    new-instance p3, Lc6/g;

    iget-object p4, p0, Lc6/b;->s:Lc6/a;

    iget-object p4, p4, Lc6/a;->c:Ljava/lang/Object;

    check-cast p4, Ljava/lang/String;

    const/16 v3, 0x41

    invoke-direct {p3, p1, v3, p2, p4}, Lc6/g;-><init>(Landroid/content/Context;ILandroid/os/Handler;Ljava/lang/String;)V

    iput-object p3, p0, Lc6/b;->l:Lc6/g;

    iget-object p3, p0, Lc6/b;->s:Lc6/a;

    iget-object p3, p3, Lc6/a;->c:Ljava/lang/Object;

    check-cast p3, Ljava/lang/String;

    sget-object p4, Lc6/d;->j:Lc6/d;

    if-eqz p4, :cond_0

    iget-object v3, p4, Lc6/g;->e:Ljava/lang/String;

    invoke-virtual {p3, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p4}, Lc6/g;->a()V

    const/4 p4, 0x0

    sput-object p4, Lc6/d;->j:Lc6/d;

    :cond_0
    sget-object p4, Lc6/d;->j:Lc6/d;

    if-nez p4, :cond_1

    new-instance p4, Lc6/d;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p4, v3, p2, p3}, Lc6/d;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;)V

    sput-object p4, Lc6/d;->j:Lc6/d;

    :cond_1
    sget-object p2, Lc6/d;->j:Lc6/d;

    iput-object p2, p0, Lc6/b;->m:Lc6/d;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p2, Lc6/d;->h:Ljava/lang/ref/WeakReference;

    iget-object p2, p2, Lc6/d;->g:Lb6/c;

    iput-object p2, p0, Lc6/b;->o:Lb6/c;

    new-instance p2, Landroid/content/IntentFilter;

    const-string p3, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {p2, p3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string p3, "package"

    invoke-virtual {p2, p3}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    iget-object p3, p0, Lc6/b;->s:Lc6/a;

    iget-object p3, p3, Lc6/a;->c:Ljava/lang/Object;

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p2, p3, v2}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    invoke-virtual {p1, v1, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    sget p2, Lc6/b;->v:I

    if-gtz p2, :cond_2

    invoke-virtual {p0, p1}, Lc6/b;->j(Landroid/content/Context;)V

    :cond_2
    invoke-virtual {p0}, Lc6/b;->g()V

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p2

    if-eqz p2, :cond_4

    iget-boolean p2, p0, Lc6/b;->q:Z

    if-eqz p2, :cond_3

    goto :goto_0

    :cond_3
    const-string p2, "attachedToWindow"

    invoke-virtual {v0, p2}, Lq0/c;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc6/b;->c(Landroid/view/WindowManager$LayoutParams;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x12

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "app://"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p0

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "v"

    invoke-virtual {p0, v1, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    const/16 v0, 0x13

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "cv"

    invoke-virtual {p0, v1, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.launcher3.WINDOW_OVERLAY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final b(I)V
    .locals 5

    sget v0, Lc6/b;->v:I

    const/16 v1, 0x12c

    const/16 v2, 0xa

    iget-object v3, p0, Lc6/b;->j:Lq0/c;

    if-ge v0, v2, :cond_0

    const-string v0, "hideOverlay"

    invoke-virtual {v3, v1, v0}, Lq0/c;->b(ILjava/lang/String;)V

    iget-object v0, p0, Lc6/b;->o:Lb6/c;

    if-eqz v0, :cond_0

    :try_start_0
    check-cast v0, Lb6/a;

    invoke-virtual {v0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v2

    const/16 v4, 0x4b1

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v4, 0x6

    invoke-virtual {v0, v2, v4}, Lb6/a;->Z(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-static {p1}, Landroid/support/v4/media/e;->E(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0xf

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "hideOverlay: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v1, v0}, Lq0/c;->b(ILjava/lang/String;)V

    iget-object v0, p0, Lc6/b;->o:Lb6/c;

    if-eqz v0, :cond_1

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-static {p1}, Landroid/support/v4/media/e;->d(I)I

    move-result p1

    const-string v2, "overlay_animation_type"

    invoke-virtual {v0, v2, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "overlay_animation_duration"

    invoke-virtual {v0, p1, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :try_start_1
    iget-object p0, p0, Lc6/b;->o:Lb6/c;

    check-cast p0, Lb6/a;

    invoke-virtual {p0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object p1

    invoke-static {p1, v0}, Lq5/b;->a(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    const/16 v0, 0x13

    invoke-virtual {p0, p1, v0}, Lb6/a;->Z(Landroid/os/Parcel;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception p0

    const-string p1, "DrawerOverlayClient"

    const-string v0, "Unable to close overlay"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-void
.end method

.method public final c(Landroid/view/WindowManager$LayoutParams;)V
    .locals 3

    iget-object v0, p0, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lc6/b;->f()V

    return-void

    :cond_1
    iget-object p1, p0, Lc6/b;->o:Lb6/c;

    if-eqz p1, :cond_2

    :try_start_0
    iget-object v0, p0, Lc6/b;->e:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    check-cast p1, Lb6/a;

    invoke-virtual {p1}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v1

    sget v2, Lq5/b;->a:I

    invoke-virtual {v1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x5

    invoke-virtual {p1, v1, v0}, Lb6/a;->Z(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 p1, 0x0

    iput-object p1, p0, Lc6/b;->o:Lb6/c;

    :cond_2
    return-void
.end method

.method public d()V
    .locals 4

    iget-object v0, p0, Lc6/b;->e:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    iget-boolean v3, p0, Lc6/b;->q:Z

    if-nez v3, :cond_0

    iget-object v3, p0, Lc6/b;->n:Lf/h0;

    invoke-virtual {v0, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    iput-boolean v2, p0, Lc6/b;->q:Z

    iget-object v0, p0, Lc6/b;->l:Lc6/g;

    invoke-virtual {v0}, Lc6/g;->a()V

    iget-object v0, p0, Lc6/b;->u:Lc6/f;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iput-object v2, v0, Lc6/f;->h:Lc6/b;

    iput-object v2, v0, Lc6/f;->i:Landroid/view/WindowManager;

    iput-object v2, v0, Lc6/f;->k:Landroid/view/Window;

    iput-object v2, p0, Lc6/b;->u:Lc6/f;

    :cond_1
    iget-object v0, p0, Lc6/b;->m:Lc6/d;

    iget-object v3, v0, Lc6/d;->h:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc6/b;

    goto :goto_0

    :cond_2
    move-object v3, v2

    :goto_0
    if-eqz v3, :cond_3

    invoke-virtual {v3, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    iput-object v2, v0, Lc6/d;->h:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lc6/g;->a()V

    sget-object p0, Lc6/d;->j:Lc6/d;

    if-ne p0, v0, :cond_3

    sput-object v2, Lc6/d;->j:Lc6/d;

    :cond_3
    return-void
.end method

.method public e()V
    .locals 3

    iget-boolean v0, p0, Lc6/b;->q:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc6/b;->m:Lc6/d;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lc6/d;->i:Z

    iget-object v1, v0, Lc6/d;->g:Lb6/c;

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lc6/g;->a()V

    :cond_1
    iget-object v0, p0, Lc6/b;->l:Lc6/g;

    invoke-virtual {v0}, Lc6/g;->a()V

    iget v0, p0, Lc6/b;->p:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Lc6/b;->p:I

    iget-object v1, p0, Lc6/b;->o:Lb6/c;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;

    if-eqz v2, :cond_2

    :try_start_0
    check-cast v1, Lb6/a;

    invoke-virtual {v1, v0}, Lb6/a;->a0(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    iget v0, p0, Lc6/b;->p:I

    iget-object p0, p0, Lc6/b;->j:Lq0/c;

    const-string v1, "stateChanged "

    invoke-virtual {p0, v0, v1}, Lq0/c;->b(ILjava/lang/String;)V

    return-void
.end method

.method public final f()V
    .locals 7

    iget-object v0, p0, Lc6/b;->o:Lb6/c;

    if-eqz v0, :cond_7

    :try_start_0
    iget-object v0, p0, Lc6/b;->u:Lc6/f;

    if-nez v0, :cond_0

    new-instance v0, Lc6/f;

    invoke-direct {v0}, Lc6/f;-><init>()V

    iput-object v0, p0, Lc6/b;->u:Lc6/f;

    :cond_0
    iget-object v0, p0, Lc6/b;->u:Lc6/f;

    invoke-virtual {v0, p0}, Lc6/f;->Y(Lc6/b;)V

    sget v0, Lc6/b;->v:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x4

    if-ge v0, v2, :cond_2

    iget-object v0, p0, Lc6/b;->o:Lb6/c;

    iget-object v2, p0, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;

    iget-object v4, p0, Lc6/b;->u:Lc6/f;

    iget-object v5, p0, Lc6/b;->s:Lc6/a;

    iget v5, v5, Lc6/a;->a:I

    check-cast v0, Lb6/a;

    invoke-virtual {v0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v6

    invoke-static {v6, v2}, Lq5/b;->a(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    if-nez v4, :cond_1

    invoke-virtual {v6, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v6, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    :goto_0
    invoke-virtual {v6, v5}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, v6, v3}, Lb6/a;->Z(Landroid/os/Parcel;I)V

    goto :goto_2

    :cond_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "layout_params"

    iget-object v4, p0, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, v2, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v2, "configuration"

    iget-object v4, p0, Lc6/b;->e:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v2, "client_options"

    iget-object v4, p0, Lc6/b;->s:Lc6/a;

    iget v4, v4, Lc6/a;->a:I

    invoke-virtual {v0, v2, v4}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget-object v2, p0, Lc6/b;->s:Lc6/a;

    iget-object v2, v2, Lc6/a;->e:Ljava/lang/Object;

    move-object v4, v2

    check-cast v4, Landroid/graphics/Bitmap;

    if-eqz v4, :cond_3

    const-string v4, "partner_overlay_icon"

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v0, v4, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v2, "google_overlay_is_default"

    iget-object v4, p0, Lc6/b;->s:Lc6/a;

    iget-boolean v4, v4, Lc6/a;->b:Z

    invoke-virtual {v0, v2, v4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "partner_overlay_product_name"

    iget-object v4, p0, Lc6/b;->s:Lc6/a;

    iget-object v4, v4, Lc6/a;->d:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v2, v4}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object v2, p0, Lc6/b;->o:Lb6/c;

    iget-object v4, p0, Lc6/b;->u:Lc6/f;

    check-cast v2, Lb6/a;

    invoke-virtual {v2}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v5

    invoke-static {v5, v0}, Lq5/b;->a(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    if-nez v4, :cond_4

    invoke-virtual {v5, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    goto :goto_1

    :cond_4
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    :goto_1
    const/16 v0, 0xe

    invoke-virtual {v2, v5, v0}, Lb6/a;->Z(Landroid/os/Parcel;I)V

    :goto_2
    sget v0, Lc6/b;->v:I

    if-ge v0, v3, :cond_6

    iget v0, p0, Lc6/b;->p:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_5

    iget-object p0, p0, Lc6/b;->o:Lb6/c;

    check-cast p0, Lb6/a;

    invoke-virtual {p0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1}, Lb6/a;->Z(Landroid/os/Parcel;I)V

    return-void

    :cond_5
    iget-object p0, p0, Lc6/b;->o:Lb6/c;

    check-cast p0, Lb6/a;

    invoke-virtual {p0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {p0, v0, v1}, Lb6/a;->Z(Landroid/os/Parcel;I)V

    return-void

    :cond_6
    iget-object v0, p0, Lc6/b;->o:Lb6/c;

    iget p0, p0, Lc6/b;->p:I

    check-cast v0, Lb6/a;

    invoke-virtual {v0, p0}, Lb6/a;->a0(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_7
    return-void
.end method

.method public final g()V
    .locals 3

    iget-boolean v0, p0, Lc6/b;->q:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroidx/activity/e;

    const/16 v1, 0x13

    invoke-direct {v0, v1, p0}, Landroidx/activity/e;-><init>(ILjava/lang/Object;)V

    iget-object p0, p0, Lc6/b;->i:Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Landroidx/activity/e;->run()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public final h(I)V
    .locals 4

    iget v0, p0, Lc6/b;->r:I

    if-eq v0, p1, :cond_3

    iput p1, p0, Lc6/b;->r:I

    and-int/lit8 v0, p1, 0x1

    and-int/lit8 p1, p1, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    if-eq v2, v0, :cond_1

    move v2, v1

    :cond_1
    iget-object p0, p0, Lc6/b;->h:Lc6/c;

    check-cast p0, Lvb/b;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onServiceStateChanged: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lvb/b;->h:Lum/c;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lvb/b;->b()V

    invoke-virtual {p0, v1}, Lvb/b;->a(Z)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final i(Lc6/a;)V
    .locals 5

    const-string v0, "DrawerOverlayClient"

    iget-object v1, p0, Lc6/b;->s:Lc6/a;

    iget v2, v1, Lc6/a;->a:I

    iget v3, p1, Lc6/a;->a:I

    iget-object v4, p0, Lc6/b;->j:Lq0/c;

    if-eq v2, v3, :cond_1

    iput-object p1, p0, Lc6/b;->s:Lc6/a;

    iget-object p1, p0, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lc6/b;->f()V

    :cond_0
    iget-object p0, p0, Lc6/b;->s:Lc6/a;

    iget p0, p0, Lc6/a;->a:I

    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v0, 0x1c

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "setClientOptions "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Lq0/c;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    sget v2, Lc6/b;->v:I

    const/16 v3, 0xa

    if-ge v2, v3, :cond_2

    return-void

    :cond_2
    iget-object v1, v1, Lc6/a;->e:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_5

    iget-object v1, p1, Lc6/a;->e:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Bitmap;

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    :try_start_0
    iput-object p1, p0, Lc6/b;->s:Lc6/a;

    iget-object p1, p0, Lc6/b;->o:Lb6/c;

    if-eqz p1, :cond_4

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v1, "partner_overlay_icon"

    iget-object v2, p0, Lc6/b;->s:Lc6/a;

    iget-object v2, v2, Lc6/a;->e:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "partner_overlay_product_name"

    iget-object v2, p0, Lc6/b;->s:Lc6/a;

    iget-object v2, v2, Lc6/a;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "google_overlay_is_default"

    iget-object v2, p0, Lc6/b;->s:Lc6/a;

    iget-boolean v2, v2, Lc6/a;->b:Z

    invoke-virtual {p1, v1, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object p0, p0, Lc6/b;->o:Lb6/c;

    check-cast p0, Lb6/a;

    invoke-virtual {p0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {v1, p1}, Lq5/b;->a(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    const/16 p1, 0x14

    invoke-virtual {p0, v1, p1}, Lb6/a;->Z(Landroid/os/Parcel;I)V

    const-string p0, "updateClientOptions"

    invoke-virtual {v4, p0}, Lq0/c;->a(Ljava/lang/String;)V

    return-void

    :cond_4
    const-string p0, "updateClientOptions not called since the overlay has not yet attached"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "updateClientOptions() to set partner overlay icon failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5
    :goto_0
    return-void
.end method

.method public final j(Landroid/content/Context;)V
    .locals 1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object p0, p0, Lc6/b;->s:Lc6/a;

    iget-object p0, p0, Lc6/a;->c:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-static {p1, p0}, Lc6/b;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const/16 p1, 0x80

    invoke-virtual {v0, p0, p1}, Landroid/content/pm/PackageManager;->resolveService(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p0

    const/4 p1, 0x1

    if-eqz p0, :cond_1

    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object p0, p0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "service.api.version"

    invoke-virtual {p0, v0, p1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, Lc6/b;->v:I

    return-void

    :cond_1
    :goto_0
    sput p1, Lc6/b;->v:I

    return-void
.end method
