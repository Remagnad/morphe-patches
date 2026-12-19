.class Lcom/honeyspace/common/stub/SamsungAccountManager$2;
.super Lcom/msc/sa/aidl/b;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/stub/SamsungAccountManager;->initSaCallback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/common/stub/SamsungAccountManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/stub/SamsungAccountManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager$2;->this$0:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-direct {p0}, Lcom/msc/sa/aidl/b;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceiveAccessToken(IZLandroid/os/Bundle;)V
    .locals 2

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager$2;->this$0:Lcom/honeyspace/common/stub/SamsungAccountManager;

    const-string v1, "cc"

    invoke-virtual {p3, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->h(Lcom/honeyspace/common/stub/SamsungAccountManager;Ljava/lang/String;)V

    invoke-static {}, Lcom/honeyspace/common/stub/StubUtils;->isPDEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager$2;->this$0:Lcom/honeyspace/common/stub/SamsungAccountManager;

    const-string v1, "access_token"

    invoke-virtual {p3, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->f(Lcom/honeyspace/common/stub/SamsungAccountManager;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager$2;->this$0:Lcom/honeyspace/common/stub/SamsungAccountManager;

    const-string v1, "auth_server_url"

    invoke-virtual {p3, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Lcom/honeyspace/common/stub/SamsungAccountManager;->g(Lcom/honeyspace/common/stub/SamsungAccountManager;Ljava/lang/String;)V

    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "onReceiveAccessToken() requestID : "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", isSuccess : "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", cc : "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager$2;->this$0:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-static {p1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->e(Lcom/honeyspace/common/stub/SamsungAccountManager;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/honeyspace/common/stub/SamsungAccountManager;->l()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, ", accessToken : "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager$2;->this$0:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-static {p1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->c(Lcom/honeyspace/common/stub/SamsungAccountManager;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", authServerUrl : "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/honeyspace/common/stub/SamsungAccountManager$2;->this$0:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-static {p1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->d(Lcom/honeyspace/common/stub/SamsungAccountManager;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string p1, "Edge.SamsungAccountManager"

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/honeyspace/common/stub/SamsungAccountManager$2;->this$0:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-static {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->k(Lcom/honeyspace/common/stub/SamsungAccountManager;)V

    return-void
.end method

.method public onReceiveAuthCode(IZLandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onReceiveChecklistValidation(IZLandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onReceiveDisclaimerAgreement(IZLandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onReceivePasswordConfirmation(IZLandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onReceiveRLControlFMM(IZLandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onReceiveRubinRequest(IZLandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onReceiveSCloudAccessToken(IZLandroid/os/Bundle;)V
    .locals 0

    return-void
.end method
