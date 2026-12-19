.class public final Lbk/b;
.super Lcom/honeyspace/common/reflection/AbstractBaseReflection;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public h:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lbk/b;->e:I

    .line 2
    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lbk/b;->h:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lbk/b;->e:I

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lbk/b;->e:I

    .line 4
    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    .line 5
    iput-object p1, p0, Lbk/b;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/Object;Ljava/lang/String;)Landroid/content/Context;
    .locals 7

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v4, p0, Lbk/b;->h:Ljava/lang/Object;

    check-cast v4, Lbk/a;

    const/4 v5, 0x0

    if-nez v4, :cond_0

    new-instance v4, Lbk/a;

    invoke-direct {v4, v5}, Lbk/a;-><init>(Ljava/lang/Object;)V

    iput-object v4, p0, Lbk/b;->h:Ljava/lang/Object;

    :cond_0
    iget-object v4, p0, Lbk/b;->h:Ljava/lang/Object;

    check-cast v4, Lbk/a;

    new-array v6, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v6, v3

    invoke-virtual {v4, v1, v6}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->createInstance([Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x3

    new-array v4, v1, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v4, v3

    aput-object v2, v4, v0

    const/4 v2, 0x2

    const-class v6, Landroid/os/UserHandle;

    aput-object v6, v4, v2

    new-array v6, v1, [Ljava/lang/Object;

    aput-object p3, v6, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v6, v0

    aput-object p1, v6, v2

    const-string p1, "createPackageContextAsUser"

    invoke-virtual {p0, p2, p1, v4, v6}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    move-object v5, p0

    check-cast v5, Landroid/content/Context;

    :cond_1
    return-object v5
.end method

.method public final b(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    .locals 8

    iget-object v0, p0, Lbk/b;->h:Ljava/lang/Object;

    check-cast v0, Lbk/a;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lbk/a;

    invoke-direct {v0, v1}, Lbk/a;-><init>(Landroid/support/v4/media/e;)V

    iput-object v0, p0, Lbk/b;->h:Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lbk/b;->h:Ljava/lang/Object;

    check-cast v0, Lbk/a;

    const-string v2, "getPackageManager"

    invoke-virtual {v0, v2}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeStaticMethod(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v5

    const-wide/16 v4, 0x0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v2, v6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v7

    const-string p1, "getApplicationInfo"

    invoke-virtual {p0, v0, p1, v3, v2}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    move-object v1, p0

    check-cast v1, Landroid/content/pm/ApplicationInfo;

    :cond_1
    return-object v1
.end method

.method public final c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Ljava/lang/String;

    aput-object v3, v1, v2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p2, v0, v2

    const-string p2, "getSystemService"

    invoke-virtual {p0, p1, p2, v1, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final d(Ljava/lang/Object;)I
    .locals 1

    const-string v0, "getUserId"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final e(Landroid/os/Binder;IZ)V
    .locals 8

    const-string v0, "getDefault"

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeStaticMethod(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lbk/b;->h:Ljava/lang/Object;

    check-cast v1, Lbk/a;

    if-nez v1, :cond_0

    new-instance v1, Lbk/a;

    invoke-direct {v1}, Lbk/a;-><init>()V

    iput-object v1, p0, Lbk/b;->h:Ljava/lang/Object;

    :cond_0
    iget-object p0, p0, Lbk/b;->h:Ljava/lang/Object;

    check-cast p0, Lbk/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/os/IBinder;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-class v3, Ljava/lang/String;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v5

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v1, v6

    const-string p1, "CocktailBarService"

    aput-object p1, v1, v7

    const-string p1, "setProcessImportant"

    invoke-virtual {p0, v0, p1, v2, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public final getBaseClassName()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lbk/b;->e:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "android.view.IWindowManager"

    return-object p0

    :pswitch_0
    const-string p0, "com.android.internal.telephony.TelephonyProperties"

    return-object p0

    :pswitch_1
    const-string p0, "android.content.pm.IPackageManager"

    return-object p0

    :pswitch_2
    const-string p0, "android.content.Context"

    return-object p0

    :pswitch_3
    const-string p0, "android.app.ActivityManagerNative"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final loadStaticFields()V
    .locals 2

    iget v0, p0, Lbk/b;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->loadStaticFields()V

    return-void

    :pswitch_0
    const-string v0, "PROPERTY_SIM_STATE"

    const-string v1, "gsm.sim.state"

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getStringStaticValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lbk/b;->h:Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
