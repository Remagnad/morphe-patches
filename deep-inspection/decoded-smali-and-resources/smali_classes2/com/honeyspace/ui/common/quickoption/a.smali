.class public final synthetic Lcom/honeyspace/ui/common/quickoption/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Z

.field public final synthetic i:Landroid/widget/FrameLayout;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lcom/honeyspace/common/log/LogTag;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/FrameLayout;Ljava/lang/Object;Lcom/honeyspace/common/log/LogTag;ZLjava/lang/Object;I)V
    .locals 0

    iput p6, p0, Lcom/honeyspace/ui/common/quickoption/a;->e:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/a;->i:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/a;->j:Ljava/lang/Object;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/a;->k:Lcom/honeyspace/common/log/LogTag;

    iput-boolean p4, p0, Lcom/honeyspace/ui/common/quickoption/a;->h:Z

    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/a;->l:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 11

    iget v0, p0, Lcom/honeyspace/ui/common/quickoption/a;->e:I

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/a;->l:Ljava/lang/Object;

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/a;->k:Lcom/honeyspace/common/log/LogTag;

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/a;->j:Ljava/lang/Object;

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/a;->i:Landroid/widget/FrameLayout;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    move-object v5, v4

    check-cast v5, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-boolean v8, p0, Lcom/honeyspace/ui/common/quickoption/a;->h:Z

    move-object v9, v1

    check-cast v9, Landroid/content/pm/ShortcutInfo;

    move-object v10, p1

    invoke-static/range {v5 .. v10}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->b(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;ZLandroid/content/pm/ShortcutInfo;Landroid/view/View;)V

    return-void

    :goto_0
    check-cast v4, Leb/u1;

    check-cast v3, Lcom/honeyspace/sdk/source/entity/FolderItem;

    check-cast v2, Lcom/honeyspace/common/utils/DisplayHelper;

    check-cast v1, Landroid/widget/ImageView;

    sget p1, Leb/u1;->q:I

    const-string p1, "this$0"

    invoke-static {v4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$displayHelper"

    invoke-static {v2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$this_run"

    invoke-static {v1, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "click add apps button "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;->onEditorAction(I)V

    :cond_0
    invoke-virtual {v4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->E()Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {v4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->i:I

    invoke-virtual {v4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->P0()Z

    move-result v1

    const/4 v5, 0x1

    invoke-virtual {p1, v5, v0, v3, v1}, Lcom/honeyspace/common/utils/AppPickerUtils;->setFolderState(ZILcom/honeyspace/sdk/source/entity/FolderItem;Z)V

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "com.sec.android.app.launcher.apppicker.AppPickerActivity"

    invoke-direct {v0, v1, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const v0, 0x10008000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/quickoption/a;->h:Z

    if-eqz p0, :cond_2

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/DisplayHelper;->getClassicDexActivityOptions()Landroid/app/ActivityOptions;

    move-result-object p0

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    invoke-virtual {v0, p1, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_2

    :cond_2
    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_2
    invoke-virtual {v4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    sget-object p1, Lhb/y0;->i:Lhb/y0;

    invoke-virtual {p0, p1}, Lhb/i0;->F0(Lhb/y0;)V

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const p1, 0x7f130076

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
