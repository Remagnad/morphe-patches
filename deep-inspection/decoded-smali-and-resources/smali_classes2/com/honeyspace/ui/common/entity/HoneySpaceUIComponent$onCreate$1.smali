.class final Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/f;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/f;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/content/Context;

    check-cast p2, Landroid/content/Intent;

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$1;->invoke(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/Object;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_1

    .line 2
    sget-object v1, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    .line 3
    iget-object p2, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getOmcOperator()Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    move-result-object v3

    .line 4
    iget-object p2, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getAutoInstallsLayout()Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    move-result-object v4

    .line 5
    iget-object p2, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getRestoredAppLauncher()Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;

    move-result-object v5

    .line 6
    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_0

    move-object p2, p1

    check-cast p2, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    move-object v6, p2

    move-object v2, p3

    .line 7
    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/util/PackageUtils;->makeLaunchIntent(Ljava/lang/Object;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object p2

    :cond_1
    if-eqz p2, :cond_5

    .line 8
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    .line 9
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 10
    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/Display;->getDisplayId()I

    move-result v1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    const/4 v1, 0x1

    .line 11
    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 12
    new-instance v1, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {v1, v0}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setResumedAffordanceAnimation(Ljava/lang/Object;)V

    .line 13
    instance-of v1, p3, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v1, :cond_4

    .line 14
    check-cast p3, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isDeepShortcut()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 15
    invoke-static {p0, p1, p3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->access$startShortcutNoAnim(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutItem;)V

    goto :goto_2

    .line 16
    :cond_3
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_2

    .line 17
    :cond_4
    instance-of p0, p3, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p0, :cond_5

    .line 18
    new-instance p0, Lcom/honeyspace/common/reflection/ContextReflection;

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/ContextReflection;-><init>()V

    .line 19
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 20
    check-cast p3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p3

    .line 21
    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/honeyspace/common/reflection/ContextReflection;->startActivityAsUser(Ljava/lang/Object;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    :cond_5
    :goto_2
    return-void
.end method
