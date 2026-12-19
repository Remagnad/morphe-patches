.class final Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->loadString()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.model.WorkProfileStringCache$loadString$1"
    f = "WorkProfileStringCache.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/model/WorkProfileStringCache;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;-><init>(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Launcher.WORK_PROFILE_EDU"

    sget v2, Lcom/honeyspace/ui/common/R$string;->work_profile_edu_work_apps:I

    invoke-static {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWorkProfileEdu(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Launcher.WORK_PROFILE_FOLDER_EDU"

    sget v2, Lcom/honeyspace/ui/common/R$string;->work_apps_are_marked_with_a_eclipsis:I

    invoke-static {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWorkProfileFolderEdu(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Launcher.WORK_PROFILE_EDU_ACCEPT"

    sget v2, Lcom/honeyspace/ui/common/R$string;->work_profile_edu_accept:I

    invoke-static {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWorkProfileEduAccept(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Launcher.WORK_PROFILE_PAUSED_TITLE"

    sget v2, Lcom/honeyspace/ui/common/R$string;->work_apps_paused_title:I

    invoke-static {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWorkProfilePausedTitle(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Launcher.WORK_PROFILE_PAUSED_DESCRIPTION"

    sget v2, Lcom/honeyspace/ui/common/R$string;->work_apps_paused_body:I

    invoke-static {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWorkProfilePausedDescription(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Launcher.WORK_PROFILE_PAUSE_BUTTON"

    sget v2, Lcom/honeyspace/ui/common/R$string;->work_apps_pause_btn_text:I

    invoke-static {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWorkProfilePauseButton(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Launcher.WORK_PROFILE_ENABLE_BUTTON"

    sget v2, Lcom/honeyspace/ui/common/R$string;->work_apps_enable_btn_text:I

    invoke-static {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWorkProfileEnableButton(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$string;->knox_work:I

    const-string v2, "Launcher.ALL_APPS_WORK_TAB"

    invoke-static {p1, v0, v2, v1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setAllAppsWorkTab(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "Launcher.ALL_APPS_PERSONAL_TAB"

    sget v3, Lcom/honeyspace/ui/common/R$string;->knox_personal:I

    invoke-static {p1, v0, v2, v3}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setAllAppsPersonalTab(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "Launcher.ALL_APPS_WORK_TAB_ACCESSIBILITY"

    sget v3, Lcom/honeyspace/ui/common/R$string;->all_apps_button_work_label:I

    invoke-static {p1, v0, v2, v3}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setAllAppsWorkTabAccessibility(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "Launcher.ALL_APPS_PERSONAL_TAB_ACCESSIBILITY"

    sget v3, Lcom/honeyspace/ui/common/R$string;->all_apps_button_personal_label:I

    invoke-static {p1, v0, v2, v3}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setAllAppsPersonalTabAccessibility(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "Launcher.WORK_FOLDER_NAME"

    invoke-static {p1, v0, v2, v1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWorkFolderName(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Launcher.WIDGETS_WORK_TAB"

    sget v2, Lcom/honeyspace/ui/common/R$string;->widgets_full_sheet_work_tab:I

    invoke-static {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWidgetsWorkTab(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Launcher.WIDGETS_PERSONAL_TAB"

    sget v2, Lcom/honeyspace/ui/common/R$string;->widgets_full_sheet_personal_tab:I

    invoke-static {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setWidgetsPersonalTab(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;->this$0:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-static {p0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "Launcher.DISABLED_BY_ADMIN_MESSAGE"

    sget v1, Lcom/honeyspace/ui/common/R$string;->msg_disabled_by_admin:I

    invoke-static {p0, p1, v0, v1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->setDisabledByAdminMessage(Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
