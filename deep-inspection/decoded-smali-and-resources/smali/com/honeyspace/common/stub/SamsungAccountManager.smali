.class public Lcom/honeyspace/common/stub/SamsungAccountManager;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;
    }
.end annotation


# static fields
.field private static final ACCESS_TOKEN:Ljava/lang/String; = "access_token"

.field private static final AUTH_SERVER_URL:Ljava/lang/String; = "auth_server_url"

.field public static final CLIENT_ID:Ljava/lang/String; = "k467xkhq6a"

.field private static final COUNTRY_CODE:Ljava/lang/String; = "cc"

.field private static final DEBUG:Z

.field private static final EDGE_COUNTRYCODE_HANDLER:Ljava/lang/String; = "edge_countrycode"

.field private static final SERVICE_KEY:Ljava/lang/String; = "4A38B44CEDAD46F658B3C7766D3B4559"

.field private static final TAG:Ljava/lang/String; = "Edge.SamsungAccountManager"


# instance fields
.field private mAccessToken:Ljava/lang/String;

.field private mAuthServerUrl:Ljava/lang/String;

.field private mBgHandler:Landroid/os/Handler;

.field private mCallback:Lcom/msc/sa/aidl/c;

.field private mCountryCode:Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mISaService:Lcom/msc/sa/aidl/f;

.field private mListener:Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;

.field private mRegisterCode:Ljava/lang/String;

.field private mServiceConnection:Landroid/content/ServiceConnection;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Landroid/os/Debug;->semIsProductDev()Z

    move-result v0

    sput-boolean v0, Lcom/honeyspace/common/stub/SamsungAccountManager;->DEBUG:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "NONE"

    iput-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCountryCode:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mAccessToken:Ljava/lang/String;

    iput-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mAuthServerUrl:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/common/stub/SamsungAccountManager;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->lambda$updateCountryCodeByProvider$0(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/common/stub/SamsungAccountManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->lambda$sendResultToMainThread$1()V

    return-void
.end method

.method public static bridge synthetic c(Lcom/honeyspace/common/stub/SamsungAccountManager;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mAccessToken:Ljava/lang/String;

    return-object p0
.end method

.method public static bridge synthetic d(Lcom/honeyspace/common/stub/SamsungAccountManager;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mAuthServerUrl:Ljava/lang/String;

    return-object p0
.end method

.method public static bridge synthetic e(Lcom/honeyspace/common/stub/SamsungAccountManager;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public static bridge synthetic f(Lcom/honeyspace/common/stub/SamsungAccountManager;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mAccessToken:Ljava/lang/String;

    return-void
.end method

.method public static bridge synthetic g(Lcom/honeyspace/common/stub/SamsungAccountManager;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mAuthServerUrl:Ljava/lang/String;

    return-void
.end method

.method public static bridge synthetic h(Lcom/honeyspace/common/stub/SamsungAccountManager;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCountryCode:Ljava/lang/String;

    return-void
.end method

.method public static bridge synthetic i(Lcom/honeyspace/common/stub/SamsungAccountManager;Lcom/msc/sa/aidl/f;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mISaService:Lcom/msc/sa/aidl/f;

    return-void
.end method

.method private initSaCallback()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/stub/SamsungAccountManager$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/common/stub/SamsungAccountManager$2;-><init>(Lcom/honeyspace/common/stub/SamsungAccountManager;)V

    iput-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCallback:Lcom/msc/sa/aidl/c;

    return-void
.end method

.method public static bridge synthetic j(Lcom/honeyspace/common/stub/SamsungAccountManager;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->requestAccessToken(Landroid/content/Context;)V

    return-void
.end method

.method public static bridge synthetic k(Lcom/honeyspace/common/stub/SamsungAccountManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->sendResultToMainThread()V

    return-void
.end method

.method public static bridge synthetic l()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/stub/SamsungAccountManager;->DEBUG:Z

    return v0
.end method

.method private synthetic lambda$sendResultToMainThread$1()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mListener:Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;->onResult()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$updateCountryCodeByProvider$0(Landroid/content/Context;)V
    .locals 1

    const-string v0, "k467xkhq6a"

    invoke-static {p1, v0}, Lcom/honeyspace/common/stub/SamsungAccountProviderHelper;->getCountryCode(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCountryCode:Ljava/lang/String;

    invoke-direct {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->sendResultToMainThread()V

    return-void
.end method

.method private requestAccessToken(Landroid/content/Context;)V
    .locals 10

    const-string v0, "com.msc.sa.aidl.ISAService"

    const-string v1, "Edge.SamsungAccountManager"

    const-string v2, "requestAccessToken()"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mISaService:Lcom/msc/sa/aidl/f;

    const-string v3, "FAIL"

    if-nez v2, :cond_1

    const-string p1, "ISaService is null"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v3, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCountryCode:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mListener:Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;->onResult()V

    :cond_0
    return-void

    :cond_1
    :try_start_0
    iget-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCallback:Lcom/msc/sa/aidl/c;

    if-nez v2, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->initSaCallback()V

    :cond_2
    iget-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mISaService:Lcom/msc/sa/aidl/f;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCallback:Lcom/msc/sa/aidl/c;

    check-cast v2, Lcom/msc/sa/aidl/d;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v6, "k467xkhq6a"

    const-string v7, "4A38B44CEDAD46F658B3C7766D3B4559"

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v9
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v8, v0}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz v5, :cond_3

    invoke-interface {v5}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v4

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v8, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, v2, Lcom/msc/sa/aidl/d;->e:Landroid/os/IBinder;

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-interface {v2, v5, v8, v9, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_4

    sget v2, Lcom/msc/sa/aidl/e;->e:I

    :cond_4
    invoke-virtual {v9}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v9}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v9}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    iput-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mRegisterCode:Ljava/lang/String;

    invoke-static {p1}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object p1

    const-string v2, "com.osp.app.signin"

    invoke-virtual {p1, v2}, Landroid/accounts/AccountManager;->getAccountsByType(Ljava/lang/String;)[Landroid/accounts/Account;

    move-result-object p1

    array-length p1, p1

    if-gtz p1, :cond_6

    iget-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mListener:Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;->onResult()V

    :cond_5
    return-void

    :cond_6
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    invoke-static {}, Lcom/honeyspace/common/stub/StubUtils;->isPDEnabled()Z

    move-result v2
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v6, "cc"

    if-eqz v2, :cond_7

    :try_start_3
    const-string v2, "access_token"

    const-string v7, "auth_server_url"

    filled-new-array {v6, v2, v7}, [Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_7
    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v2

    :goto_1
    const-string v6, "additional"

    invoke-virtual {p1, v6, v2}, Landroid/os/BaseBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    iget-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mISaService:Lcom/msc/sa/aidl/f;

    iget-object v6, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mRegisterCode:Ljava/lang/String;

    check-cast v2, Lcom/msc/sa/aidl/d;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    invoke-virtual {v7, v0}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v7, v6}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v7, v4}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    iget-object p1, v2, Lcom/msc/sa/aidl/d;->e:Landroid/os/IBinder;

    const/4 v0, 0x3

    invoke-interface {p1, v0, v7, v8, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    if-nez p1, :cond_8

    sget p1, Lcom/msc/sa/aidl/e;->e:I

    :cond_8
    invoke-virtual {v8}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v8}, Landroid/os/Parcel;->readInt()I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    goto :goto_2

    :catchall_0
    move-exception p1

    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    throw p1

    :catchall_1
    move-exception p1

    invoke-virtual {v9}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    throw p1
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "requestAccessToken() RemoteException : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v3, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCountryCode:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mListener:Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;

    if-eqz p0, :cond_9

    invoke-interface {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;->onResult()V

    :cond_9
    :goto_2
    return-void
.end method

.method private sendResultToMainThread()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandler:Landroid/os/Handler;

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/honeyspace/common/stub/a;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0}, Lcom/honeyspace/common/stub/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startServiceConnection(Landroid/content/Context;)V
    .locals 3

    new-instance v0, Lcom/honeyspace/common/stub/SamsungAccountManager$1;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/common/stub/SamsungAccountManager$1;-><init>(Lcom/honeyspace/common/stub/SamsungAccountManager;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mServiceConnection:Landroid/content/ServiceConnection;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.msc.action.samsungaccount.REQUEST_SERVICE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.osp.app.signin"

    const-string v2, "com.msc.sa.service.RequestService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p0, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private updateCountryCodeByProvider(Landroid/content/Context;)V
    .locals 3

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "edge_countrycode"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    iget-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mBgHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mBgHandler:Landroid/os/Handler;

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mBgHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mBgHandler:Landroid/os/Handler;

    new-instance v1, Lf/e;

    const/16 v2, 0xd

    invoke-direct {v1, v2, p0, p1}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public bindService(Landroid/content/Context;)V
    .locals 3

    invoke-static {p1}, Lcom/honeyspace/common/stub/SamsungAccountProviderHelper;->isSupportCountryCode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/honeyspace/common/stub/StubUtils;->isPDEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "bindService "

    const-string v2, "Edge.SamsungAccountManager"

    invoke-static {v1, v0, v2}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->updateCountryCodeByProvider(Landroid/content/Context;)V

    goto :goto_1

    :cond_1
    invoke-direct {p0, p1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->startServiceConnection(Landroid/content/Context;)V

    :goto_1
    return-void
.end method

.method public getAccessToken()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mAccessToken:Ljava/lang/String;

    return-object p0
.end method

.method public getAuthServerUrl()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mAuthServerUrl:Ljava/lang/String;

    return-object p0
.end method

.method public getCountryCode()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public setListener(Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mListener:Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;

    return-void
.end method

.method public unbindService(Landroid/content/Context;)V
    .locals 6

    const-string v0, "Edge.SamsungAccountManager"

    :try_start_0
    const-string v1, "release SamsungAccountManager"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mISaService:Lcom/msc/sa/aidl/f;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mRegisterCode:Ljava/lang/String;

    check-cast v1, Lcom/msc/sa/aidl/d;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v5, "com.msc.sa.aidl.ISAService"

    invoke-virtual {v3, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v1, v1, Lcom/msc/sa/aidl/d;->e:Landroid/os/IBinder;

    const/4 v2, 0x2

    const/4 v5, 0x0

    invoke-interface {v1, v2, v3, v4, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-nez v1, :cond_0

    sget v1, Lcom/msc/sa/aidl/e;->e:I

    :cond_0
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v4}, Landroid/os/Parcel;->readInt()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    throw p0

    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {p1, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    iput-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mServiceConnection:Landroid/content/ServiceConnection;

    :cond_2
    iput-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mCallback:Lcom/msc/sa/aidl/c;

    iput-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mListener:Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;

    iget-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandler:Landroid/os/Handler;

    if-eqz p1, :cond_3

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iput-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandler:Landroid/os/Handler;

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mBgHandler:Landroid/os/Handler;

    if-eqz p1, :cond_4

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iput-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mBgHandler:Landroid/os/Handler;

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandlerThread:Landroid/os/HandlerThread;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/os/HandlerThread;->quit()Z

    iput-object v2, p0, Lcom/honeyspace/common/stub/SamsungAccountManager;->mHandlerThread:Landroid/os/HandlerThread;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "release exception : "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_1
    return-void
.end method
